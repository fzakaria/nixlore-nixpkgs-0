From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:33:42 +0000
Message-ID: <429189.rc2241452803@nixpkgs.nixlore.dev>
In-Reply-To: <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2241452803
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os.nix b/nixos/tests/nixos-test-driver/multi-os.nix
> @@ -0,0 +1,79 @@
> [...]
> +    # A macOS VM
> +    daisy = {
> +      system.stateVersion = 6;
> +      virtualisation.diskImage = "${nixThePlanet.packages.${hostPkgs.stdenv.hostPlatform.system}.macos-ventura-image}";
> +      virtualisation.qemu.options = [
> +        "-drive" "if=pflash,format=raw,readonly=on,file=${nixThePlanet.legacyPackages.${hostPkgs.stdenv.hostPlatform.system}.osx-kvm}/OVMF_CODE.fd"
> +        "-drive" "if=pflash,format=raw,readonly=on,file=${nixThePlanet.legacyPackages.${hostPkgs.stdenv.hostPlatform.system}.osx-kvm}/OVMF_VARS-1920x1080.fd"
> +        "-drive" "id=OpenCoreBoot,if=virtio,snapshot=on,readonly=on,format=qcow2,file=${nixThePlanet.legacyPackages.${hostPkgs.stdenv.hostPlatform.system}.osx-kvm}/OpenCore/OpenCore.qcow2"

OpenCore is, of course, open, and we have from‐source builds of EDK II and OVMF. It would be unfortunate to consume it in the form of opaque binary blobs from the somewhat messy OSX-KVM repository that contains things like decompiled macOS code. (Again only relevant for `x86_64-darwin` anyway, though.)
