From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 20:50:26 +0000
Message-ID: <543034.rc4507753905@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4507558252@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4507558252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507753905
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      unitConfig.ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
> +
> +      serviceConfig = {

Hmmm... In my case stopping the service responds immediately and inspecting its journal seems to confirm:

```
nov. 08 21:46:04 aero-server systemd[1]: Stopping iSponsorBlockTV - SponsorBlock client for YouTube TV...
░░ Subject: A stop job for unit isponsorblocktv.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit isponsorblocktv.service has begun execution.
░░ 
░░ The job identifier is 12940313.
nov. 08 21:46:04 aero-server iSponsorBlockTV[3982634]: Aborted.
nov. 08 21:46:04 aero-server iSponsorBlockTV[3982634]: Exited
nov. 08 21:46:04 aero-server systemd[1]: isponsorblocktv.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit isponsorblocktv.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
nov. 08 21:46:04 aero-server systemd[1]: isponsorblocktv.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit isponsorblocktv.service has entered the 'failed' state with result 'exit-code'.
nov. 08 21:46:04 aero-server systemd[1]: Stopped iSponsorBlockTV - SponsorBlock client for YouTube TV.
░░ Subject: A stop job for unit isponsorblocktv.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit isponsorblocktv.service has finished.
░░ 
░░ The job identifier is 12940313 and the job result is done.
nov. 08 21:46:04 aero-server systemd[1]: isponsorblocktv.service: Consumed 457ms CPU time over 2min 35.040s wall clock time, 52.5M memory peak, 20.5K incomin>
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit isponsorblocktv.service completed and consumed the indicated resources.
```
