From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Thu, 08 Jan 2026 15:43:51 +0000
Message-ID: <476906.c3724460687@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3724460687
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to be coming from this line
```
# nm-device.c:13959
if (!nm_device_sysctl_ip_conf_set(self, AF_INET, "forwarding", val_str))
    _LOGW(LOGD_DEVICE,
          "error setting IPv4 forwarding to '%s': %s",
          val_str,
          nm_strerror_native(errno));
```

so either one of `nm_device_get_ip_iface_from_platform`, `nm_platform_sysctl_ip_conf_get`, or `nm_platform_sysctl_ip_conf_set` calls failed.

The first seems to get the name of an interface and the other two for reading/writing a kernel sysctl, which is something I think NetworkManager does by itself (not hardened), not via wpa_supplicant (hardened).
