From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 14:41:45 +0000
Message-ID: <510468.rc3106996052@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3106518438@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3106518438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3106996052
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -35,9 +35,12 @@
> [...]
>  
>  GIT_TAGS_PREFIX = "refs/tags/"
> +AUTO_BRANCH = ""
>  
>  VERSION_DATE_PATTERN = re.compile(r"(\d{4}-\d{2}-\d{2})$")
>  VERSION_TAG_PATTERN = re.compile(r"^(.+?)-unstable-")
> +NON_RELEASE_TAG_PREFIXES = ("pre-",)
> +RELEASE_VERSION_PATTERN = re.compile(r"^(?:[^\d]*)?(\d[\w.\-]*)$")

That site appears to use a different regex engine so it doesn't really help here. But, I did simplify it a little more testing in https://regex101.com/ in python mode.

https://github.com/user-attachments/assets/74d4ddbc-104f-4565-bc37-0c25dfcd0e8c

The regex is just used to catch tagged releases better for real world repos so we actually get the latest tags / version numbers instead of relying on a library that expects specific formats.
