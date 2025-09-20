From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 18:37:33 +0000
Message-ID: <444420.c3315163290@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315163290
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Well, I think in the limit of “a package cannot stop depending on another package on a stable release, because it’d break overrides”… that’s basically just fully accepting Hyrum’s law as policy, I think. There’s nothing you could do there other than not update the package; the newer version will make any overrides ineffective. We don’t keep `.overrideAttrs` stable on release branches, either, which is why I think `.override` regrettably mixes explicit API and monkey‐patching.

Explicit feature flags intended as stable API are things we should be careful about breaking on stable branches, of course, even when those feature flags are of package type. (But if the flag is to enable or disable a dependency, it still may be unavoidable.)
