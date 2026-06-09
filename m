From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:13:44 +0000
Message-ID: <525997.rc3378078758@nixpkgs.nixlore.dev>
In-Reply-To: <525997.r4455486452@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.r4455486452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378078758
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/make-dist-info.nix b/pkgs/by-name/pr/prototools/make-dist-info.nix
> @@ -0,0 +1,14 @@
> [...]
> +  version,
> +}:
> +
> +writeText "${pname}-METADATA" ''
> +  Metadata-Version: 2.4
> +  Name: ${pname}
> +  Version: ${version}
> +''

Using `Metadata-Version: 2.4` may reduce compatibility with older Python tooling (depending on which metadata parser is used). If the goal is only to satisfy `importlib.metadata`, consider using a more widely supported metadata version (e.g., 2.1) unless there's a specific need for 2.4.
