From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 04:45:23 +0000
Message-ID: <450370.c3392905857@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392905857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried reproducing this with the following NixOS test but everything worked as expected:
```
{
  pkgs,
  ...
}:

{
  name = "xen-guest-agent";

  nodes.machine = {
    systemd.packages = [ pkgs.xen-guest-agent ];
    systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];
  };

  testScript = ''
    machine.wait_for_unit("xen-guest-agent.service")
  '';
}
```
I suspect some other part of your config is causing this problem. Please provide a way to reproduce this if you want us to help.
