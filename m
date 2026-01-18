From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sun, 18 Jan 2026 06:49:57 +0000
Message-ID: <481126.c3764985769@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3764985769
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did more investigation. The directory `/run/redmine` is created during service startup, but it seems the symlinks from there to the state directory are missing, which are created by systemd-tmpfiles.

@wentasah I assume your Redmine instance is still not working. Please try running `systemd-tmpfiles --create` and then `systemctl start redmine`. Even if it does not fix the issue, it should allow you to start Redmine again.
