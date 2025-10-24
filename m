From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 15:03:15 +0000
Message-ID: <439674.c3443632175@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#issuecomment-3443632175
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, vendored dependencies (especially vendored binaries) should be replaced at build-time with the package available in Nixpkgs. This reduces duplication across packages and allows us to easily apply security fixes for the dependency.

If the file just exists in the repository, definitely replace it. If it's downloaded by one of our builders (buildMavenPackage etc.), I'm inclined to not do that, simply because there isn't much precedent for doing that.

---

<small>I do have opinions on the binaries downloaded by Gradle, Maven etc., but those aren't really relevant.</small>
