From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 25 Aug 2025 08:24:02 +0000
Message-ID: <436676.rc2297447824@nixpkgs.nixlore.dev>
In-Reply-To: <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2297447824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +        static const int buildTime = $SOURCE_DATE_EPOCH;
> +        static const String commitHash = '${rev}';
> +      }
> +      EOL
> +    '';
> +
> +    # The app attempts to get the total size of TMPDIR at startup.
> +    extraWrapProgramArgs = "--run 'export TMPDIR=\"$(mktemp -d)\"'";

```suggestion
    extraWrapProgramArgs = ''
      --run 'export TMPDIR="$(mktemp -d)"'
    '';
```
