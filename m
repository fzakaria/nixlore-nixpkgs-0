From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 14:37:21 +0000
Message-ID: <559623.c5572208203@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5572208203
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, replying to https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5572071279: we will definitely investigate retaining Qt bundling, including the `qmlimportscanner` lookup and strip failures. Finder and Spotlight launch must work; terminal-only operation is not acceptable.

The current approach retains the application bundle and wraps its executable in `Contents/MacOS`, not just the command-line launcher. That wrapper supplies the Qt environment without shell initialization. However, we have not verified native Finder or Spotlight launch, so this does not settle your concern.

We're turning on our M2 Macbook to confirm native bundling and Finder/Spotlight launch behavior.
