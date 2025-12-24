From: "skissue" <skissue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Wed, 24 Dec 2025 17:25:04 +0000
Message-ID: <473068.c3690280369@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3690280369
X-GitHub-Login: skissue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The socket can be autostarted with
> 
> ```
> systemd.sockets."polkit-agent-helper".wantedBy = [ "sockets.target" ];
> ```

Thanks! That works perfectly.

> `polkit-kde-agent` (and other third-party agents) need to be rebuilt with polkit 127 to get them to work with a suid-less `polkit-agent-helper`.

Thanks, I assumed so after I was able to get hyprpolkitagent working with an updated `polkit` override.

I'm going to go ahead and update this PR to remove the SUID wrapper. Still unsure what to do about the packages with a hard dependency on the wrapper 😕.
