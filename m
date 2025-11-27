From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Thu, 27 Nov 2025 17:56:33 +0000
Message-ID: <447604.c3586932606@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3586932606
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising, that is odd, will look into it.

Glide also fails to build on macOS as the newer Firefox version now requires SDK 26.1... I tried updating the SDK version but it looks like `pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json` depends on https://github.com/apple-oss-distributions/distribution-macOS, and apple haven't added a tag for 26.1 yet.

Curious if there's any historical precedent for handling a scenario like this? I'm considering just patching the check that Firefox does to allow 26.0 as it's unlikely to actually break anything based off of https://bugzilla.mozilla.org/show_bug.cgi?id=1998070#c0
