From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Tue, 27 Jan 2026 11:23:29 +0000
Message-ID: <483740.rc2731536372@nixpkgs.nixlore.dev>
In-Reply-To: <483740.rc2726678738@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev> <483740.rc2726678738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#discussion_r2731536372
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -233,40 +233,93 @@ def find_first_matching_rpath_with_origin(binary: Path, lib_dir: Path, rpaths: l
> [...]
> +        """Output an event immediately. In structured mode, output JSON. In human-readable mode, output human-readable text."""
> +        if self.structured:
> +            event_type = type(event).__name__
> +            event_data = asdict(event)
> +            print(json.dumps({event_type: event_data}, default=str))
> +        else:
> +            print(event.to_human_readable_str())
> +

I refactored this, adding a `Logger.debug` function that checks for structured or not. I pushed it as a commit on top for easier review.
