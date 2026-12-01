From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: unbreak packages on darwin (4/8)
Date: Tue, 01 Dec 2026 16:47:18 +0000
Message-ID: <596122.c7318232114@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122#issuecomment-7318232114
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need more time to debug why `slimevr-server` built fine in my local macOS `nixpkgs-review` but failed in `nixpkgs-review-gha`. Dropping `slimevr-server` from this PR for now, I'll address it in a separate PR.

It likely needs the `JAVA_TOOL_OPTIONS=-Djava.net.preferIPv4Stack=true` fix for gradle on darwin, local network alone is usually not enough for gradle.

Edit: Yep, it fails with `"Could not connect to the Gradle daemon"` so that fixes it.
