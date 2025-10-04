From: "domcyrus" <domcyrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Sat, 04 Oct 2025 17:05:36 +0000
Message-ID: <445289.c3368418600@nixpkgs.nixlore.dev>
In-Reply-To: <445289@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#issuecomment-3368418600
X-GitHub-Login: domcyrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dvaerum, thanks for opening this PR.

I'm the maintainer of RustNet and I've done quite a few improvements lately. I noticed you seem to have gotten stuck on v0.9.0+ due to the `libbpf-sys` build complexity.

I now provide pre-built binaries for Linux that would bypass the eBPF build issues. For v0.13.0 (latest), binaries are available at:
https://github.com/domcyrus/rustnet/releases/tag/v0.13.0

Instead of building from source, you could create a binary package. Here's an example of how it could look:

```nix
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  libpcap,
  zlib,
}:

stdenv.mkDerivation rec {
  pname = "rustnet";
  version = "0.13.0";

  src = fetchurl {
    url = "https://github.com/domcyrus/rustnet/releases/download/v${version}/rustnet-${version}-${
      if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"
    }.tar.gz";
    hash = ""; # Run nix-prefetch-url to get this
  };

  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [ libpcap zlib ];

  installPhase = ''
    runHook preInstall
    install -Dm755 rustnet $out/bin/rustnet
    runHook postInstall
  '';

  meta = {
    description = "Cross-platform network monitoring terminal UI tool built with Rust";
    homepage = "https://github.com/domcyrus/rustnet";
    changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ dvaerum ];
    mainProgram = "rustnet";
    platforms = [ "x86_64-linux" "aarch64-linux" ];
  };
}
```

I assume that the `autoPatchelfHook` will automatically handle the libpcap linking that you'd normally do manually in other package managers.

Let me know if you have questions or would like to revive this PR with this approach.
