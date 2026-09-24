From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hddfancontrol: dynamically build list of drives is broken
Date: Thu, 24 Sep 2026 03:59:04 +0000
Message-ID: <565714.c5807332871@nixpkgs.nixlore.dev>
In-Reply-To: <565714@nixpkgs.nixlore.dev>
References: <565714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565714#issuecomment-5807332871
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI You can replace
```
services.hddfancontrol.settings.hdd.disks = [
  "`find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \"`"
];
```

with
```
services.hddfancontrol.settings.hdd.disks = [
  "scsi"
];
```

Upstream code: https://github.com/desbma/hddfancontrol/blob/2.1.2/src/cl.rs#L165-L169
