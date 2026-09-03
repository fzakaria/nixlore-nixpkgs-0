From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] home-assistant: 2026.8.3 -> 2026.9.0
Date: Thu, 03 Sep 2026 03:03:26 +0000
Message-ID: <559280.rc3920641927@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280#discussion_r3920641927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -199,11 +199,15 @@ def name_to_attr_path(req: str, packages: dict[str, dict[str, str]]) -> str | No
>      for name in names:
>          # treat "-" and "_" equally
>          name = re.sub("[-_]", "[-_]", name)
> +        # Packages from the main python package set contain a python(minor).(major)- prefix,
> +        # but packages that only exist in home-assistant's own constructed pythonPackages do not.

That's just not true. You used `buildPythonApplication`.
