From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: macOS 27 Golden Gate permissions issues
Date: Thu, 10 Sep 2026 17:22:28 +0000
Message-ID: <559515.c5622685220@nixpkgs.nixlore.dev>
In-Reply-To: <559515@nixpkgs.nixlore.dev>
References: <559515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559515#issuecomment-5622685220
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I saw this a few days ago but didn't really have much to add. Nixcord got caught up because I replace the executable inside Discord's `.app` with a small C launcher (C gives me a native march o binary, which `rcodesign` requires for the app's entry point)

Discord on here already wraps the CLI command to stage modules and disable updates, but launching the `.app` from finder _bypasses_ that wrapper. The C launcher makes sure the setup runs for GUI launches too, including deploying patched Krisp when enabled and passing configured CLI args, it runs those helpers and then `exec`s the original Discord executable
