From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:18 +0000
Message-ID: <525997.rc3378155716@nixpkgs.nixlore.dev>
In-Reply-To: <525997.r4455571446@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.r4455571446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155716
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
> +  Metadata-Version: 2.1
> +  Name: ${pname}
> +  Version: ${version}
> +''

The METADATA content lines are indented, which makes them start with leading whitespace. In core metadata (RFC822-like) format, leading whitespace indicates a continuation line; this can make the file invalid/unparseable by tooling like importlib.metadata. Remove the leading spaces so headers begin in column 0.
