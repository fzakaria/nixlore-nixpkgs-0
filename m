From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 04 Sep 2026 22:24:55 +0000
Message-ID: <507455.rc3938264123@nixpkgs.nixlore.dev>
In-Reply-To: <507455.rc3922980133@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.rc3922980133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3938264123
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
> @@ -31,6 +31,10 @@
>      if optional schema exists. Its invocation will be replaced with TRUE
>      for known schemas.
>  
> +  - `preferDefaultSchemaSource`: when true, generated patches will first

> Why is this a configurable? In which places do we actually rely on this being false / want to keep it that way?

Please see https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5547087562; I believe the last 2 paragraphs specifically answer these questions.

> I assume as all patches are generated and vendored in the impact should be clearly visible?

Yes, any change to a consumer of `makeHardcodeGsettingsPatch` should be visible in a PR. If the other 4 call-sites are also changed to the default-first approach, their respective patches would be regenerated and the diff would be reviewable.
