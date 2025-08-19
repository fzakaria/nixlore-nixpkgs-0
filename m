From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.0.0-1.25319.11 -> 5.0.0-2.25371.17
Date: Tue, 19 Aug 2025 14:35:24 +0000
Message-ID: <434481.rc2285481047@nixpkgs.nixlore.dev>
In-Reply-To: <434481.patch.6642ea4b0926@nixpkgs.nixlore.dev>
References: <434481@nixpkgs.nixlore.dev> <434481.patch.6642ea4b0926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434481#discussion_r2285481047
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
> @@ -17,30 +17,78 @@
> [...]
> -  },
>    {
>      "pname": "MessagePack.Annotations",
>      "version": "2.5.198",
>      "hash": "sha256-WnXjX2pGroKn+KukCgPeUUZAkz2S6CdMrCc9P2VcBDQ=",
>      "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.198/messagepack.annotations.2.5.198.nupkg"
>    },
> +  {

This added a bunch of runtime package references that will break when SDKs are updated.  See:

https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3201024318
