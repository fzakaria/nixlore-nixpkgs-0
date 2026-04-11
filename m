From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 15:36:19 +0000
Message-ID: <506089.rc3068219903@nixpkgs.nixlore.dev>
In-Reply-To: <506089.rc3068020624@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.rc3068020624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3068219903
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py b/pkgs/applications/networking/instant-messengers/discord/patch-krisp.py

I don't think it nets out tho

ARM64 already reads `__text` as a vectorized u32 view via `array.array(...)`

I benchmarked swapping it for `struct.unpack` and it's like ~160x slower on a 60 MB `.text`, so that's a hard no, I'd say

You can try yourself with:
```bash
python3 -c "
  import array, struct, timeit
  data = bytes(range(256)) * 4096  # 1 MiB
  t1 = timeit.timeit(lambda: array.array('I', data), number=1000)
  t2 = timeit.timeit(lambda: list(struct.iter_unpack('<I', data)),
  number=1000)
  t3 = timeit.timeit(lambda: struct.unpack(f'<{len(data)//4}I', data),
  number=1000)
  print(f'array.array(I):     {t1:.3f}s')
  print(f'struct.iter_unpack: {t2:.3f}s')
  print(f'struct.unpack bulk: {t3:.3f}s')
  b = b'\xfe\xff\xff\xff'
  t4 = timeit.timeit(lambda: int.from_bytes(b, 'little', signed=True),
  number=1_000_000)
  t5 = timeit.timeit(lambda: struct.unpack('<i', b)[0], number=1_000_000)
  print(f'int.from_bytes (1M):   {t4:.3f}s')
  print(f'struct.unpack <i (1M): {t5:.3f}s')
"
```
My numbers on Python 3.13 / darwin:
```
array.array(I):     0.022s
struct.iter_unpack: 11.778s
struct.unpack bulk: 3.530s
int.from_bytes (1M):   0.080s
struct.unpack <i (1M): 0.061s
```
The x86 side decodes one rel32 per hit with `int.from_bytes(..., signed=True)` `struct.unpack(...)` saves ~20 ns per call, which is irrelevant

For the opcode constants, one-per-line with comments + the A64 diagram reads better to me than an `IntEnum` of raw opcodes, but I'll add type hints
