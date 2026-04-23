From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Thu, 23 Apr 2026 17:25:43 +0000
Message-ID: <501336.c4306424748@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4306424748
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I get is a little different, the work around of deleting /var/lib/libvirt/secrets/secrets-encryption-key and restarting the service worked for a bit but now libvirtd still fails:

```
× libvirtd.service - libvirt legacy monolithic daemon
     Loaded: loaded (/etc/systemd/system/libvirtd.service; enabled; preset: ignored)
    Drop-In: /nix/store/kfv4kxsbpwsynggm1gvrm1a08m32y6cq-system-units/libvirtd.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Thu 2026-04-23 13:22:35 EDT; 2min 44s ago
 Invocation: 7d7b6773961343fc8348646dfbbcf0b6
TriggeredBy: ● libvirtd-admin.socket
             ● libvirtd.socket
             ● libvirtd-ro.socket
       Docs: man:libvirtd(8)
             https://libvirt.org/
    Process: 228353 ExecStartPre=/nix/store/4fln4kfch5d30jsmlfgdibk09l3d6xfc-unit-script-libvirtd-pre-start/bin/libvirtd-pre-start (code=exited, status=0/SUCCESS)
    Process: 228356 ExecStart=/nix/store/gb7g778g3xpwh02q8ayf4jh63k29z8gn-libvirt-12.2.0/sbin/libvirtd $LIBVIRTD_ARGS (code=exited, status=243/CREDENTIALS)
   Main PID: 228356 (code=exited, status=243/CREDENTIALS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 3.6M
        CPU: 63ms

Apr 23 13:22:33 aegir systemd[1]: Starting libvirt legacy monolithic daemon...
Apr 23 13:22:35 aegir (libvirtd)[228356]: libvirtd.service: Failed to set up credentials: No such file or directory
Apr 23 13:22:35 aegir (libvirtd)[228356]: libvirtd.service: Failed at step CREDENTIALS spawning /nix/store/gb7g778g3xpwh02q8ayf4jh63k29z8gn-libvirt-12.2.0/sbin/libvirtd: No such file or directory
Apr 23 13:22:35 aegir systemd[1]: libvirtd.service: Main process exited, code=exited, status=243/CREDENTIALS
Apr 23 13:22:35 aegir systemd[1]: libvirtd.service: Failed with result 'exit-code'.
Apr 23 13:22:35 aegir systemd[1]: Failed to start libvirt legacy monolithic daemon.
```
