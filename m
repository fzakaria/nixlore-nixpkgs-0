From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:29:07 +0000
Message-ID: <478575.rc2678921206@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678706077@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678706077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678921206
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix b/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix

I could do that, but then I guess I should do the same for the PyCharm overrides and the `overrideAttr` changes? I could move all of them into a second PR, then we can prove that the `extendMkDerivation` change isn't causing any rebuilds or if it does we can at least isolate better why and test it more.

IIRC even just switching to `extendMkDerivation` caused all the IDEs to rebuild locally when I tested, but I could have also messed something up or may have introduced very subtle changes that caused rebuilds.

I did do diffs of all files in the outputs and only found changes in the hashes, even after the other changes, but I'm also not sure if this is actually a correct test to see that I didn't cause any accidental functional changes here.
