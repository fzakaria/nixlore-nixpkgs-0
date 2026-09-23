From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: 0.10.1 -> 0.11.0
Date: Wed, 23 Sep 2026 14:49:34 +0000
Message-ID: <565938.rc4083790924@nixpkgs.nixlore.dev>
In-Reply-To: <565938.rc4083202762@nixpkgs.nixlore.dev>
References: <565938@nixpkgs.nixlore.dev> <565938.rc4083202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565938#discussion_r4083790924
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
> @@ -4,27 +4,74 @@
> [...]
> +  version = "0.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "git-bug";
>      repo = "git-bug";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-iLYhVv6QMZStuNtxvvIylFSVb1zLfC58NU2QJChFfug=";
> +    sha256 = "sha256-DhU77AjIIGnrOrmUQ2/6kMYMrgLiX5bQ1EUxxyX8EwY=";

Upstream might have moved the tag. They mentioned having trouble with the release workflow, though I'd assumed they only redid the Github release over the same tag.

Sources diffoscope
```
$ diffoscope /nix/store/zxrklxd528z305jlid3yw2kb1nkc1sjk-source /nix/store/rwxb2rx593aknv5zgcg34piv65yykqxg-source
--- /nix/store/zxrklxd528z305jlid3yw2kb1nkc1sjk-source
+++ /nix/store/rwxb2rx593aknv5zgcg34piv65yykqxg-source
│   --- /nix/store/zxrklxd528z305jlid3yw2kb1nkc1sjk-source/.goreleaser.yaml
├── +++ /nix/store/rwxb2rx593aknv5zgcg34piv65yykqxg-source/.goreleaser.yaml
│ @@ -114,24 +114,24 @@
│  
│  sboms:
│    - id: archive
│      artifacts: archive
│  
│  # Keyless signing: in CI, cosign gets its identity from the GitHub OIDC token,
│  # so there is no key to manage. Signing the checksum file covers every artifact
│ -# listed in it with a single signature.
│ +# listed in it with a single signature. The signature and the certificate both
│ +# go in one sigstore bundle, which is the only output format cosign v3 writes.
│  signs:
│    - cmd: cosign
│      artifacts: checksum
│      output: true
│ -    certificate: "${artifact}.pem"
│ +    signature: "${artifact}.sigstore.json"
│      args:
│        - sign-blob
│ -      - "--output-certificate=${certificate}"
│ -      - "--output-signature=${signature}"
│ +      - "--bundle=${signature}"
│        - "${artifact}"
│        - "--yes"
│  
│  checksum:
│    name_template: checksums.txt
│  
│  snapshot:
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │  
│ │ -  Size: 4022       Blocks: 8          IO Block: 4096   regular file
│ │ +  Size: 4092       Blocks: 8          IO Block: 4096   regular file
│ │  Device: 0,42       Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │  
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
