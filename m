From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 21:31:17 +0000
Message-ID: <453372.c3444981832@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3444981832
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's `lldb` assembler dump:
```
(lldb) c
Process 86038 resuming
Process 86038 stopped
* thread #1, name = 'MainThread', queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x151848000)
    frame #0: 0x00000001105feb34 XUL`nsPNGEncoder::AddImageFrame(unsigned char const*, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, nsTSubstring<char16_t> const&) + 852
XUL`nsPNGEncoder::AddImageFrame:
->  0x1105feb34 <+852>: ldr    w12, [x10], #0x4
    0x1105feb38 <+856>: lsr    w13, w12, #24
    0x1105feb3c <+860>: sturb  w13, [x14, #-0x1]
    0x1105feb40 <+864>: cmp    w13, #0xff
Target 0: (firefox) stopped.
```
The corresponding C++ code is:
```
void nsPNGEncoder::ConvertHostARGBRow(const uint8_t* aSrc, uint8_t* aDest,
                                      uint32_t aPixelWidth,
                                      bool aUseTransparency) {
  uint32_t pixelStride = aUseTransparency ? 4 : 3;
  for (uint32_t x = 0; x < aPixelWidth; x++) {
    const uint32_t& pixelIn = ((const uint32_t*)(aSrc))[x];
    uint8_t* pixelOut = &aDest[x * pixelStride];                                  // <- ldr    w12, [x10], #0x4

    uint8_t alpha = (pixelIn & 0xff000000) >> 24;                              // <- w13, w12, #24
    pixelOut[pixelStride - 1] = alpha;  // overwritten below if pixelStride == 3               // <- sturb  w13, [x14, #-0x1]
```
Here's `ministack` dump of registers:
```
Thread 0 MainThread (crashed) - tid: 259
 0  XUL!nsPNGEncoder::ConvertHostARGBRow(unsigned char const*, unsigned char*, unsigned int, bool) [nsPNGEncoder.cpp : 689]
    Found by: inlining
 1  XUL!nsPNGEncoder::AddImageFrame(unsigned char const*, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, nsTSubstring<char16_t> const&) [nsPNGEncoder.cpp : 287 + 0x2c]
      x0 = 0x0000000161242500     x1 = 0x0000000000000000
      x2 = 0x0000000000000000     x3 = 0x0000000000000000
      x4 = 0x0000000000000000     x5 = 0x0000000000000000
      x6 = 0x0000000000000000     x7 = 0x0000000000000000
      x8 = 0x000000bfffff70c0     x9 = 0x0000000000024000
     x10 = 0x000000015358c000    x11 = 0x0000000161266500
     x12 = 0x0000000000000000    x13 = 0x0000000000000000
     x14 = 0x0000000161266504    x15 = 0x0000000000000000
     x16 = 0x00000000ffffffff    x17 = 0x000000011969ce2b
     x18 = 0x0000000000000000    x19 = 0x0000000161282ff0
     x20 = 0x0000000000000000    x21 = 0x0000000000000000
     x22 = 0x0000000161242500    x23 = 0x0000000000000004
     x24 = 0x0000000161282fe0    x25 = 0x0000000000000300
     x26 = 0x0000000153568000    x27 = 0x0000000000000004
     x28 = 0x0000000000000000     fp = 0x000000016bbb58d0
      lr = 0x0000000113afea8c     sp = 0x000000016bbb5780
      pc = 0x0000000113afeb34
    Found by: given as instruction pointer in context
 2  XUL!nsPNGEncoder::InitFromData(unsigned char const*, unsigned int, unsigned int, unsigned int, unsigned int, unsigned int, nsTSubstring<char16_t> const&) [nsPNGEncoder.cpp : 72 + 0x1c]
     x19 = 0x0000000161282fe0    x20 = 0x000000016bbb5c80
     x21 = 0x0000000000000002    x22 = 0x0000000000000300
     x23 = 0x00000000000000c0    x24 = 0x000000c0000000c0
     x25 = 0x0000000153568000    x26 = 0x0000000000000000
     x27 = 0x000000016bbb5c10    x28 = 0x000000016bbb5c50
      fp = 0x000000016bbb5920     sp = 0x000000016bbb58e0
      pc = 0x0000000113afe4b8
    Found by: call frame info
```
I think it means that `aDest` passed as `x10 = 0x000000015358c000` is invalid?

The `aDest` is passed as `row.get()` from this code:
```
    UniquePtr<uint8_t[]> row = MakeUniqueFallible<uint8_t[]>(aWidth * 4);
    if (NS_WARN_IF(!row)) {
      return NS_ERROR_OUT_OF_MEMORY;
    }
    for (uint32_t y = 0; y < aHeight; y++) {
      ConvertHostARGBRow(&aData[y * aStride], row.get(), aWidth,
                         useTransparency);

```
