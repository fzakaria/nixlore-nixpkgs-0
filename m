From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 05:08:08 +0000
Message-ID: <450370.c3392919177@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392919177
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda  When I add `systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];` under the systemd package command, it does work

But you originally said this shouldn't be needed because it is already specified upstream

> > `systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];`
> 
> This is already specified by upstream: https://gitlab.com/xen-project/xen-guest-agent/-/blob/5c274e651c29f92fc0c418fda486373b0f34f0da/startup/xen-guest-agent.service#L10

This feels like we are back at the same problem again: the package only works if you specify a systemd service for it, because the preset is malformed
