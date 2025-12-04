From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.8.0 -> 2.8.4
Date: Thu, 04 Dec 2025 05:04:54 +0000
Message-ID: <463836.c3610162403@nixpkgs.nixlore.dev>
In-Reply-To: <463836@nixpkgs.nixlore.dev>
References: <463836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463836#issuecomment-3610162403
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran in to the bug caused by #446721 with `systemd-cat-native` not being found spamming my logs:

```log
Dec 04 04:33:23 tiny netdata[52436]: /nix/store/94ii2iy850hfmn7jhby1lkmb8i5n87n1-netdata-2.8.0/libexec/netdata/plugins.d/cgroup-name.sh: line 75: systemd-cat-native: command not found
```
Tested with overrides:
```nix
withCloudUi = true;
withIpmi = false;
```

**This PR fixes it**
