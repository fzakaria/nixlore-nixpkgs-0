From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/image/repart: flaky reproducibility with erofs and squashfs
Date: Thu, 13 Aug 2026 12:37:15 +0000
Message-ID: <552280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552280
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generating a nixos image with dm-verity is flaky due to hardlinks vs softlinks in the nix store

same issue as https://github.com/NixOS/nixpkgs/pull/114454 , but in the dm-verity codepath

problem is at least present in `mkfs.erofs` and `mkfs.squashfs`, i have not tested others

fixed by adding `image.repart.mkfsOptions.squashfs = [ "-no-hardlinks" ];`, assuming format is `squashfs`


verifier:
```
# good version
nix build git+https://git.kempinger.at/CrazyChaoz/small-dm-verity-nixos-image?rev=bd78ea323819b72bd89269c27570841c63c7eccb && sha256sum result/sev-snp-verity.raw

# always 1b89d710e999c91f1a8372f57c974578001842dfe973bef1341129c7cd7314bf 

# bad version (squashfs)
nix build git+https://git.kempinger.at/CrazyChaoz/small-dm-verity-nixos-image?rev=6a6ead7868ede2cbdc28b5ef1d289b5f755108d5 && sha256sum result/sev-snp-verity.raw

# either 
# c8657442c4314f9f76f4aa9ce6499a4225708041dd099fe69f4fc9f41fee9705 
# or 
# 50af5198e75549c2f983aeb9c909417ac484cdbc2b1145aea6be4f5c994b361c

# bad version (erofs)
nix build git+https://git.kempinger.at/CrazyChaoz/small-dm-verity-nixos-image?rev=d63fa026e86b1abe7bb6e625d758c1ea4a5b37a9 && sha256sum result/sev-snp-verity.raw

# either 
# 410a024134d187e47949b0cf6b229bcef795425b895fd320a144feee8798356c 
# or 
# cb0f62c20c5e03161dab3b4c256f76bdf8fa0073827d95b5874282c9f38dd412
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552280
