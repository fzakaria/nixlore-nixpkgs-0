From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Wed, 08 Jul 2026 09:39:49 +0000
Message-ID: <521117.c4913456128@nixpkgs.nixlore.dev>
In-Reply-To: <521117@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#issuecomment-4913456128
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I've observed some instability in Mailspring. I'm not sure if this is specific to my setup, or happens to other people. Maybe this is realted to this new packaging?

It starts leaking memory, reaching 10G, and then crashes:


```
$ systemctl --user status app-Mailspring-5142.scope
● app-Mailspring-5142.scope
     Loaded: loaded (/run/user/10000/systemd/transient/app-Mailspring-5142.scope; transient)
  Transient: yes
     Active: active (running) since Wed 2026-07-08 11:27:13 CEST; 9min ago
 Invocation: 0206a787f86443d5972476c17b3ce6f6
      Tasks: 45 (limit: 37783)
     Memory: 11.5G (peak: 11.5G)
        CPU: 21min 34.173s
     CGroup: /user.slice/user-10000.slice/user@10000.service/app.slice/app-Mailspring-5142.scope
             ├─5142 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron /nix/store/n4blrs6x1qkxjn7yqnjfbbvy1aash9zg-mailspring-1.22.0/share/mailspring/resources/app.asar --background --password-store=gnome-libsecret
             └─5301 /proc/self/exe --type=renderer --crashpad-handler-pid=5228 --enable-crash-reporter=e4b7c84b-e3dc-496f-ad98-b30e2e276662,no_channel --user-data-dir=/x/.config/Mailspring --secure-schemes=mailspring --cors-schemes=mailspring --fetch-schemes=mailspring ->

jul 08 11:27:13 y systemd[1609]: Started app-Mailspring-5142.scope.
jul 08 11:36:43 y systemd-coredump[7277]: [🡕] Process 5142 (electron) of user 10000 dumped core.

                                          Stack trace of thread 5142:
                                          #0  0x00005ec5e86dd8fd n/a (n/a + 0x0)
                                          ELF object binary architecture: AMD x86-64
```
