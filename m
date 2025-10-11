From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 06:31:07 +0000
Message-ID: <450370.c3392979470@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392979470
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I apologize. In my own environment, I was mistakenly installing it as a system package and not a systemd package like I wrote in the issue. For whatever reason, when you install xen-guest-agent as a system package and then cat the unit file as I did above, it is malformed. This is true in my experience with or without the `systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];` line in it. However, installing it as a systemd package and including the multi-user.target does cause it to work properly.
