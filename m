From: "danielwe" <danielwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Fri, 04 Sep 2026 18:18:05 +0000
Message-ID: <559848.c5544716127@nixpkgs.nixlore.dev>
In-Reply-To: <559848@nixpkgs.nixlore.dev>
References: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848#issuecomment-5544716127
X-GitHub-Login: danielwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the current test suite won't pass on macOS anyway. Providing a writeable home exposes the underlying oversight, which is that `XDG_DATA_HOME` is not respected on macOS, even though the test suite relies on it. I submitted a fix upstream at saulpw/visidata#3218. If this is merged, nothing else is needed on the nixpkgs side, as the tests will no longer try to access anything under `$HOME`.

Not sure if it would be appropriate for nixpkgs to apply the same patch while waiting for the upstream decision? It does change the behavior of the app in observable ways. Visidata will no longer see app data stored in `$HOME/Library/Application Support` (e.g., recorded macros) if `XDG_DATA_HOME` is set.
