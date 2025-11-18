From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Tue, 18 Nov 2025 09:06:40 +0000
Message-ID: <462517.c3546344409@nixpkgs.nixlore.dev>
In-Reply-To: <462517@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#issuecomment-3546344409
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KunyaKud When reviewing, please do it "on a line" in the diff, so that we get a thread for the comment :)

Generally in nixpkgs we don't pin anything unless we find issues with using the versions in nixpkgs, (in fact we even relax the requirements explicitly), and then only pin those specific ones.

opencv-headless is just a prebuilt version of opencv for platforms which can't get a "real" version from the package manager, it ships with a precompiled binary that we don't need and which wouldn't run on NixOS. 

We don't really have an equivalent of opencv-headless, we have `opencv` and `opencvFull`, so we are using the more "minimal" version here. Also it is preferable to "share" the dependency with other packages to save disk space.

Welcome to nixpkgs! :smile:
