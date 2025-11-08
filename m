From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: allow substitutes
Date: Sat, 08 Nov 2025 23:40:17 +0000
Message-ID: <457960.r3439017203@nixpkgs.nixlore.dev>
In-Reply-To: <457960@nixpkgs.nixlore.dev>
References: <457960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457960#pullrequestreview-3439017203
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

yeah, `allowSubstitutes = false` doesn't seem like the right solution to what the original PR was concerned about. `meta.license` is how we define limitations related to redistribution: if a package isn't redistributable, it should have `meta.license = unfree` (or `meta.unfree = true`). this is as true for any other derivation as it is for `requireFile`.

@matthewbauer maybe we should allow `requireFile` to pass arguments (like `meta`) through to the underlying `mkDerivation`? but 👍 to removing the `allowSubstitutes` logic here.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
