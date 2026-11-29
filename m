From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {alt-tab-macos,ethernet-connection-status,rectangle,stats,swipeaerospace,vzvm}: ensure the builds respect deployment target
Date: Sun, 29 Nov 2026 16:15:24 +0000
Message-ID: <594445.c7258741439@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445#issuecomment-7258741439
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this only happens when they're built on a newer macOS and run on an older macOS, I used Lume to set up a temporary remote builder running macOS 26

Commit: `dea8f08cd16b8316ba112fcd8f6fe09aca06e328`

---
### `aarch64-darwin` (macOS 15.8.3 host)

  ✅ 7 packages built:

- alt-tab-macos
- darwin.linux-builder-vz
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm

---
### `aarch64-darwin` (macOS 26.2 builder, `--store ssh-ng://…`)

  ✅ 7 packages built:

- alt-tab-macos
- darwin.linux-builder-vz
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm

The binaries built on macOS 26.2 are byte-identical to the ones built on macOS 15.8.3.

---
### `aarch64-darwin`: built on macOS 26.2, launched on macOS 15.8.3

Base (`104dc37bb88bf1403044de445063acaa32f3dfbc`):

  ❌ 6 packages crashed on launch:
<dl>
    <dd>alt-tab-macos
<pre>dyld[44188]: Symbol not found: _swift_coroFrameAlloc
  Referenced from: &lt;E4661DB1-21E2-3B76-AFFA-C0F1550FD474&gt; /nix/store/x43qyplchx3gsp1h8ybfm9ln36jw83bx-alt-tab-macos-11.10.2/Applications/AltTab.app/Contents/MacOS/AltTab
  Expected in:     &lt;D568D79D-A99F-398D-858D-4E335A2228F6&gt; /usr/lib/swift/libswiftCore.dylib</pre></dd>
    <dd>ethernet-connection-status
<pre>dyld[44192]: Symbol not found: _$s7SwiftUI7SectionV6create10isExpanded7content6header6footerACyxq_q0_GAA7BindingVySbGSg_q_xq0_tFZ
  Referenced from: &lt;E7C99612-A007-36ED-86AE-8C66FA8404E0&gt; /nix/store/3059fdbi3jkrjky9s2vx3zscqpv1nfxa-ethernet-connection-status-1.0.0/Applications/Ethernet Connection Status.app/Contents/MacOS/Ethernet Connection Status
  Expected in:     &lt;5C72517F-A892-3DA7-802E-A46CBD12E462&gt; /System/Library/Frameworks/SwiftUI.framework/Versions/A/SwiftUI</pre></dd>
    <dd>rectangle
<pre>dyld[44186]: Symbol not found: _$s7SwiftUI24_TagTraitWritingModifierVMa
  Referenced from: &lt;90A29454-B85B-373C-900B-5C3E695998A4&gt; /nix/store/d74mxi9yjdrz77b1nky0c73psr7baqsw-rectangle-2.0.4/Applications/Rectangle.app/Contents/MacOS/Rectangle
  Expected in:     &lt;5C72517F-A892-3DA7-802E-A46CBD12E462&gt; /System/Library/Frameworks/SwiftUI.framework/Versions/A/SwiftUI</pre></dd>
    <dd>stats
<pre>dyld[44183]: Symbol not found: _swift_coroFrameAlloc
  Referenced from: &lt;5643DAE8-B576-3582-AD17-22643A8AF657&gt; /nix/store/9qiix1awan3synrj9kpkg1h4pvj1pnhv-stats-3.0.21/Applications/Stats.app/Contents/Frameworks/Kit.framework/Kit
  Expected in:     &lt;D568D79D-A99F-398D-858D-4E335A2228F6&gt; /usr/lib/swift/libswiftCore.dylib</pre></dd>
    <dd>swipeaerospace
<pre>dyld[44190]: Library not loaded: /usr/lib/swift/libswift_DarwinFoundation1.dylib
  Referenced from: &lt;066D19EC-91DD-35A4-99B8-55C33EBA8EE8&gt; /nix/store/9di6zg3kigb74si4idn1760b3xqd6slx-blue-socket-2.0.4/lib/libSocket.dylib (built for macOS 26.0 which is newer than running OS)
  Reason: tried: &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file, not in
dyld cache)</pre></dd>
    <dd>vzvm
<pre>dyld[44193]: Library not loaded: /usr/lib/swift/libswift_DarwinFoundation1.dylib
  Referenced from: &lt;000AA4B1-7D3C-3CBD-8D16-FF763781A6E6&gt; /nix/store/i0px7y8d5bch9nzix9fbihc1ya09vf32-vzvm-1.1.0/bin/vzvm (built for macOS 26.0 which is newer than running OS)
  Reason: tried: &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file, not in
dyld cache)</pre></dd>
  </dl>

PR (`dea8f08cd16b8316ba112fcd8f6fe09aca06e328`):

  ✅ 6 packages launched:

- alt-tab-macos
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm
