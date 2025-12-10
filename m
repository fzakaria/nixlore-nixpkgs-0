From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Wed, 10 Dec 2025 00:29:44 +0000
Message-ID: <469282.r3560246438@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#pullrequestreview-3560246438
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

before
```
library ~ % systemd-analyze security jellyfin.service |grep -v '✓'
  NAME                                                        DESCRIPTION                                                                                            EXPOSURE
✗ SystemCallFilter=~@resources                                System call deny list defined for service, and @resources is not included (e.g. ioprio_set is allowed)      0.2
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                                               0.1
✗ CapabilityBoundingSet=~CAP_SYS_TIME                         Service processes may change the system clock                                                               0.2
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                                          0.2
✗ ProtectClock=                                               Service may write to the hardware clock or system clock                                                     0.2
✗ CapabilityBoundingSet=~CAP_SYS_PACCT                        Service may use acct()                                                                                      0.1
✗ CapabilityBoundingSet=~CAP_KILL                             Service may send UNIX signals to arbitrary processes                                                        0.1
✗ CapabilityBoundingSet=~CAP_WAKE_ALARM                       Service may program timers that wake up the system                                                          0.1
✗ CapabilityBoundingSet=~CAP_(DAC_*|FOWNER|IPC_OWNER)         Service may override UNIX file/IPC permission checks                                                        0.2
✗ CapabilityBoundingSet=~CAP_LINUX_IMMUTABLE                  Service may mark files immutable                                                                            0.1
✗ CapabilityBoundingSet=~CAP_IPC_LOCK                         Service may lock memory into RAM                                                                            0.1
✗ CapabilityBoundingSet=~CAP_BPF                              Service may load BPF programs                                                                               0.1
✗ CapabilityBoundingSet=~CAP_SYS_TTY_CONFIG                   Service may issue vhangup()                                                                                 0.1
✗ CapabilityBoundingSet=~CAP_SYS_BOOT                         Service may issue reboot()                                                                                  0.1
✗ CapabilityBoundingSet=~CAP_SYS_CHROOT                       Service may issue chroot()                                                                                  0.1
✗ CapabilityBoundingSet=~CAP_BLOCK_SUSPEND                    Service may establish wake locks                                                                            0.1
✗ MemoryDenyWriteExecute=                                     Service may create writable executable memory mappings                                                      0.1
✗ CapabilityBoundingSet=~CAP_LEASE                            Service may create file leases                                                                              0.1
✗ CapabilityBoundingSet=~CAP_MKNOD                            Service may create device nodes                                                                             0.1
✗ CapabilityBoundingSet=~CAP_(CHOWN|FSETID|SETFCAP)           Service may change file ownership/access mode/capabilities unrestricted                                     0.2
✗ CapabilityBoundingSet=~CAP_SET(UID|GID|PCAP)                Service may change UID/GID identities/capabilities                                                          0.3
✗ RestrictAddressFamilies=~AF_NETLINK                         Service may allocate netlink sockets                                                                        0.1
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                                                          0.1
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                       0.3
✗ CapabilityBoundingSet=~CAP_MAC_*                            Service may adjust SMACK MAC                                                                                0.1
✗ CapabilityBoundingSet=~CAP_SYS_RAWIO                        Service has raw I/O access                                                                                  0.2
✗ CapabilityBoundingSet=~CAP_SYS_PTRACE                       Service has ptrace() debugging abilities                                                                    0.3
✗ CapabilityBoundingSet=~CAP_SYS_(NICE|RESOURCE)              Service has privileges to change resource use parameters                                                    0.1
✗ DeviceAllow=                                                Service has no device ACL                                                                                   0.2
✗ CapabilityBoundingSet=~CAP_NET_ADMIN                        Service has network configuration privileges                                                                0.2
✗ ProtectSystem=                                              Service has full access to the OS file hierarchy                                                            0.2
✗ ProtectProc=                                                Service has full access to process tree (/proc hidepid=)                                                    0.2
✗ ProcSubset=                                                 Service has full access to non-process /proc files (/proc subset=)                                          0.1
✗ ProtectHome=                                                Service has full access to home directories                                                                 0.2
✗ CapabilityBoundingSet=~CAP_NET_(BIND_SERVICE|BROADCAST|RAW) Service has elevated networking privileges                                                                  0.1
✗ CapabilityBoundingSet=~CAP_AUDIT_*                          Service has audit subsystem access                                                                          0.1
✗ CapabilityBoundingSet=~CAP_SYS_ADMIN                        Service has administrator privileges                                                                        0.3
✗ PrivateNetwork=                                             Service has access to the host's network                                                                    0.5
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                            0.2

→ Overall exposure level for jellyfin.service: 4.4 OK 🙂
```
after
```
library ~ % systemd-analyze security jellyfin.service |grep -v '✓'
  NAME                                                        DESCRIPTION                                                                                         EXPOSURE
✗ SystemCallFilter=~@resources                                System call allow list defined for service, and @resources is included (e.g. ioprio_set is allowed)      0.2
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                                            0.1
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                                       0.2
✗ MemoryDenyWriteExecute=                                     Service may create writable executable memory mappings                                                   0.1
✗ RestrictAddressFamilies=~AF_NETLINK                         Service may allocate netlink sockets                                                                     0.1
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                                                       0.1
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                    0.3
✗ DeviceAllow=                                                Service has no device ACL                                                                                0.2
✗ ProtectSystem=                                              Service has limited write access to the OS file hierarchy                                                0.1
✗ ProtectHome=                                                Service has full access to home directories                                                              0.2
✗ PrivateNetwork=                                             Service has access to the host's network                                                                 0.5
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                         0.2

→ Overall exposure level for jellyfin.service: 1.8 OK 🙂
```
I personally haven't found issue with the change tho my use case is small.
not sure the purpose of logging the exposure level at every test, but there's no harm in it.

thank you

Reviewed-by: fsnkty <fsnkty@users.noreply.github.com>
