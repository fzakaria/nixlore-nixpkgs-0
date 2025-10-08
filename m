From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshm: init at 1.8.0
Date: Wed, 08 Oct 2025 18:15:06 +0000
Message-ID: <449990.rc2414661381@nixpkgs.nixlore.dev>
In-Reply-To: <449990.patch.799404675215@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev> <449990.patch.799404675215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990#discussion_r2414661381
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
> +
> +  subPackages = [ "." ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

Can you please give this a try?

```suggestion
    "-w"
    -X=github.com/Gu1llaum-3/sshm/cmd.AppVersion=$(version)
  ];
```

To improve the output for the users and add the actual version..

```bash
...ew/pr-449990]$ ./results/sshm-x86_64-linux/bin/sshm -v
sshm version dev
```
