From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Sat, 19 Sep 2026 21:57:22 +0000
Message-ID: <541612.c5745592604@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-5745592604
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 3.6.0-release.1660. @karaolidis, I moved things around a little, so another look would be very appreciated.

Things changed:
- pulled the yarn stuff into a separate `passthru.fronted`, passed to the update script via `--subpackage=frontend`
- generated a `package_info` file similar to sonarr's
- passed `--use-github-releases` to the update script (there are too many dev releases for the script to work otherwise)
- fixed the `testProjectFile` list by dropping `Test.Common` (shared tooling, not actually tests) and adding `Update.Test` (missing previously)
- switch to using upstream's `a.b.c-release.d` version pattern, and use `finalAttrs.versionForDotnet` where it's actually needed
