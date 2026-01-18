From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sun, 18 Jan 2026 07:13:49 +0000
Message-ID: <481126.c3765002617@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3765002617
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, if I run `systemctl stop redmine` and try to start it again, the error is still there. That's perhaps the same behavior you describe above.

Yeah, I expected that. Since the directory `/run/redmine` is just temporary, it's deleted at service shutdown and thus the required symlinks are deleted as well. So it's needed to run `systemd-tmpfiles --create` before service startup. systemd-tmpfiles should do that while booting though and so it shouldn't be needed to do that manually after booting.

I'm not really sure if that is usual behavior. I mean, I'm pretty sure I've restarted Redmine many times before and everything worked just fine. I don't know why the issue with systemd-tmpfiles comes up now. Maybe we should just add `systemd-tmpfiles-setup.service` as a dependency to the service config? Or is that rather a hack than a fix?
