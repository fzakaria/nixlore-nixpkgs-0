From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: fix systemd reexec/reload
Date: Thu, 08 Jan 2026 06:21:50 +0000
Message-ID: <476759.c3722230684@nixpkgs.nixlore.dev>
In-Reply-To: <476759@nixpkgs.nixlore.dev>
References: <476759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476759#issuecomment-3722230684
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia does this fix the issue for you? :smile: 

I think it would be wise for us to employ the systemd default timeout for daemon reload/reexec ([which is twice that of the normal timeout](https://github.com/systemd/systemd/blob/5366dbdbd44ba4dc0c914dd4daa1a5297e0b2bde/src/basic/constants.h#L18)) here as well, to prevent the issue of a reload/reexec never finishing and us ending up looping forever. Does it sound cool if I include that here?
