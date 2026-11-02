From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 20:09:41 +0000
Message-ID: <582335.r5742661611@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#pullrequestreview-5742661611
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102200941.FkrZW5oQqT4bBsbUE0QGBscQ-z2aeqDQXX9GQpAHhtw@z>

Changes requested.

the packaged-browser approach addresses the missing libraries and ELF interpreter behind #582297.

however, please update the apparmor integration for the new exec location. `PreviewBrowserHost.ts` generates a profile matching only `/**/tools/chrome-headless-shell/*/*/chrome-headless-shell`, whereas this change launches the browser from `/nix/store/…/libexec/t3code-browser/chrome-headless-shell`. on Ubuntu hosts enforcing user namespace restrictions, the profile will no longer cover the browser.

make the profile cover the packaged executable and handle updating an already installed profile. 

the separate installedBrowser lookup in `cli/browser.ts` should also use the packaged executable, otherwise setup continues diagnosing stale cached downloads.

please add Closes #582297 to the description as well.
