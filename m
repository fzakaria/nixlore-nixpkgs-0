From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why would someone disable `security.enableWrappers`?
Date: Mon, 11 May 2026 07:51:37 +0000
Message-ID: <518955.c4418575536@nixpkgs.nixlore.dev>
In-Reply-To: <518955@nixpkgs.nixlore.dev>
References: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955#issuecomment-4418575536
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea:

- Emit a warning or error if `security.enableWrappers = false;` *and* any wrapper is enabled.
- Change modules that use wrappers for optional functionality to be conditional on a new option for the feature or `config.security.enableWrappers` if it's interactive/minor/optimization/.... (The one thing I have in mind is `kwin_wayland`, although TBH I am assuming that's optional. There are probably others.)
- Users can explicitly disable individual wrappers they know they can live without.
