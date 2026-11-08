From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: link libxcrypt when not using PAM
Date: Sun, 08 Nov 2026 03:30:08 +0000
Message-ID: <584802.c6716731136@nixpkgs.nixlore.dev>
In-Reply-To: <584802@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802#issuecomment-6716731136
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we always include libxcrypt? It's possible for users to use the standard version (built with PAM) and set UsePAM to false.

I err'd away from always including libxcrypt since it's the risk of one more dependency for ~all users, but for a usecase that I'm not even sure has ever impacted a single user.

We can easily choose to always include libxcrypt later, if needed, whereas if we wanted to later remove that, that's harder to do (since we might be breaking usecases). We saw this when we removed Kerberos from the default OpenSSH build: https://github.com/NixOS/nixpkgs/pull/302688
