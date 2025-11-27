From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Thu, 27 Nov 2025 18:01:21 +0000
Message-ID: <447604.c3586941685@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3586941685
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for raising, that is odd, will look into it.
> 
> Glide also fails to build on macOS as the newer Firefox version now requires SDK 26.1... I tried updating the SDK version but it looks like `pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json` depends on [apple-oss-distributions/distribution-macOS](https://github.com/apple-oss-distributions/distribution-macOS?rgh-link-date=2025-11-27T17%3A56%3A33Z), and apple haven't added a tag for 26.1 yet.
> 
> Curious if there's any historical precedent for handling a scenario like this? I'm considering just patching the check that Firefox does to allow 26.0 as it's unlikely to actually break anything based off of [bugzilla.mozilla.org/show_bug.cgi?id=1998070#c0](https://bugzilla.mozilla.org/show_bug.cgi?id=1998070#c0)

We do that a lot in nixpkgs, see https://github.com/NixOS/nixpkgs/blob/e001ae3c6346e20dd64e43635c913cf022db410a/pkgs/build-support/build-mozilla-mach/142-relax-apple-sdk.patch which was previously added(removed once the requested SDK was available) but could easily be adapted by glide-browser to relax the version requirement of your SDK
