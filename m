From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/docker-rootless.nix: Docker fails to start in rootless mode
Date: Sun, 09 Aug 2026 10:51:17 +0000
Message-ID: <498639.c5231118799@nixpkgs.nixlore.dev>
In-Reply-To: <498639@nixpkgs.nixlore.dev>
References: <498639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498639#issuecomment-5231118799
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am also seeing this error;
```
Aug 09 10:33:43 hostname dockerd-rootless[3521211]: + exec rootlesskit --state-dir=/run/user/993/dockerd-rootless --net=slirp4netns --mtu=65520 --slirp4netns-sandbox=auto --slirp4netns-seccomp=auto --disable-host-l>
Aug 09 10:33:43 hostname dockerd-rootless[3521211]: [rootlesskit:parent] error: failed to setup UID/GID map: failed to compute uid/gid map: No subuid ranges found for user 993 ("git")                                
Aug 09 10:33:43 hostname systemd[3521105]: docker.service: Main process exited, code=exited, status=1/FAILURE                                                                                                          
Aug 09 10:33:43 hostname systemd[3521105]: docker.service: Failed with result 'exit-code'.                                                                                                                             
Aug 09 10:33:43 hostname systemd[3521105]: Failed to start Docker Application Container Engine (Rootless).                                                                                                             
Aug 09 10:33:45 hostname systemd[3521105]: docker.service: Scheduled restart job, restart counter is at 3.                                                                                                             
Aug 09 10:33:45 hostname systemd[3521105]: docker.service: Start request repeated too quickly.                                                                                                                         
Aug 09 10:33:45 hostname systemd[3521105]: docker.service: Failed with result 'start-limit-hit'.                                                                                                                       
Aug 09 10:33:45 hostname systemd[3521105]: Failed to start Docker Application Container Engine (Rootless).
```

for me this seems to be associated with when nixos is switch to a new config, so maybe caused by something not be up/ready when docker tries to start?
what is weirder here is am not really sure why the user `git` is trying to start a user-local docker instance at all?  it is not something it uses or have ever used.
