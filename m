From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Tue, 21 Jul 2026 17:32:54 +0000
Message-ID: <528345.rc3624311250@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3507466879@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3507466879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3624311250
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "3Beans";
> +    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
> +    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wxwidgets_3_3

it doesnt compile with strictDeps if you only put wxwidgets in buildInputs, hence why i suggested it in the first place, as strictDeps is standard now.

EDIT: oops mixed up what i suggested, it was originally in both nativeBuildInputs and buildInputs, and i thought that looked weird so i dropped it from buildInputs and it seemed to run fine, thats what i suggested.

could put it back but im not sure of the point...

> My guess is that this works because you built it locally, so wxwidgets is in your store. Later if people fetch it from the cache they might not have (this version of) wxwidgets in their store.

also this is impossible under nix
