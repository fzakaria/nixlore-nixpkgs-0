From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: prevent start when rebuilding system
Date: Mon, 02 Mar 2026 11:33:31 +0000
Message-ID: <456963.c3983823415@nixpkgs.nixlore.dev>
In-Reply-To: <456963@nixpkgs.nixlore.dev>
References: <456963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456963#issuecomment-3983823415
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

After taking time and analyze `switch-to-configuration` have found this :

```
} else if !parse_systemd_bool(new_unit_info, "Service", "X-RestartIfChanged", true)
    || parse_systemd_bool(new_unit_info, "Unit", "RefuseManualStop", false)
    || parse_systemd_bool(new_unit_info, "Unit", "X-OnlyManualStart", false)
{
    units_to_skip.insert(unit.to_string(), ());
```

That help me to make a minimal fix.

Best Regards
