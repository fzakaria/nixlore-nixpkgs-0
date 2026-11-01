From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Node.js 22 end-of-life
Date: Sun, 01 Nov 2026 23:06:47 +0000
Message-ID: <581880.c6565255575@nixpkgs.nixlore.dev>
In-Reply-To: <581880@nixpkgs.nixlore.dev>
References: <581880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581880#issuecomment-6565255575
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note, please check your closure sizes after upgrading nodejs versions and ensure they're not massively bigger afterwards. I hit a bug with npm 11.x where it does not properly prune dev dependencies on installation(and 11.x is the default with nodejs 24+), https://github.com/npm/cli/issues/8277.

This caused development deps to not be pruned with the standard `npmInstallHook` in `buildNpmPackage`. I'm not sure of a way to resolve this, so maybe some of the nodejs/npm folks in nixpkgs can weigh in here. The linked issue above says that using `--omit=dev` resolves the issue, but it didn't in my testing, as `npmInstallHook` failed to prune despite using that exact flag char-for-char in its script.

Edit: the issue above I noticed is due to the default prune being workspace-specific, however this still appears to be a regression in npm 11.x, unless I'm missing something else. thank you @caverav for noticing that issue.
