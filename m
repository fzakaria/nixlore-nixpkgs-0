From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 12:58:08 +0000
Message-ID: <518023.rc3208786178@nixpkgs.nixlore.dev>
In-Reply-To: <518023.rc3208247494@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.rc3208247494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3208786178
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -870,6 +865,12 @@ lib.mapAttrs mkLicense (
>        fullName = "ISC License";
>      };
>  
> +    json = {
> +      spdxId = "JSON";
> +      fullName = "JSON License";
> +      free = false;

Yeah, ["The Software shall be used for Good, not Evil"](https://www.json.org/license.html) is an infamous example of a use restriction that discriminates against field of endeavour, and so it is essentially universally considered a non-Free licence.

Which is, of course, very funny (and gave us [maybe the all-time greatest exchange in software licensing](https://youtu.be/-C-JoyNuQJs?t=39m45s)), but also a great way to end up arguing about what counts as evil in court. So this needs to be marked as unfree and probably not redistributable (because what if you are redistributing it for Evil?).
