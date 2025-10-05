From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghidra-server: init
Date: Sun, 05 Oct 2025 05:53:37 +0000
Message-ID: <438984.rc2404299879@nixpkgs.nixlore.dev>
In-Reply-To: <438984.patch.af252305760a@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev> <438984.patch.af252305760a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984#discussion_r2404299879
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ghidra-server.nix b/nixos/modules/services/databases/ghidra-server.nix
> @@ -0,0 +1,264 @@
> [...]
> +    wrapper.console.loglevel=${cfg.console.loglevel}
> +    wrapper.console.format=${cfg.console.format}
> +
> +    wrapper.logfile=
> +
> +    wrapper.lockfile=/run/ghidra-server/ghidra-server.lck
> +    wrapper.pidfile=/run/ghidra-server/ghidra-server.pid
> +  '';

[`ghidra-server.conf` seems to be in java properties format](https://github.com/NationalSecurityAgency/ghidra/blob/53cca61f8c118702180abb90a21952e0b0b11ef4/Ghidra/Features/GhidraServer/src/main/java/ghidra/server/ServerAdmin.java#L490-L494), it's probably  more failsafe to generate the file.

Could also consider to create an RFC42 `settings` option, with freeform settings instead maybe?

```suggestion
  mapToIndexedAttrs = xs: lib.attrsToList (lib.imap0 (i: lib.nameValuePair (toString i)) xs);
  
  ghidraServerConfig =  (lib.filterAttrsRecursive (_: v: v != null) {
    wrapper.working.dir = "$${ghidra_home};
    wrapper.tmp.path = "$${wrapper_tmpdir}"
    include = "$${classpath_frag}";

    wrapper.java.app.mainclass = "ghidra.server.remote.GhidraServer";
    wrapper.java.command = "$${java}";
    wrapper.java.umask = 027;

    wrapper.java.additional = mapToIndexedAttrs [
      # TODO: Figure out if IPv6 is supported
      "-Djava.net.preferIPv4Stack=true"
      # TODO: Figure out if file logging may be disabled
      "-DApplicationRollingFileAppender.maxBackupIndex=10"
      "-Dclasspath_frag=$${classpath_frag}"
      "-Djava.io.tmpdir=$${wrapper_tmpdir}"
      "-Djna.tmpdir=$${wrapper_tmpdir}"
      "-Dghidra.tls.server.protocols=${lib.strings.concatStringsSep ";" cfg.tls.protocols}"
      "-Djdk.tls.server.cipherSuites=${lib.strings.concatStringsSep "\\," cfg.tls.cipherSuites}"
      # TODO: Enable PKI authentication
      # "-Dghidra.cacerts=./Ghidra/cacerts";
      # TODO: Make TLS certs configurable
      # "-Dghidra.keystore=";
      # "-Dghidra.password=";
      "-Ddb.buffers.DataBuffer.compressedOutput=true"
    ];
    wrapper.java.initmemory = cfg.heapMin;
    wrapper.java.maxmemory = cfg.heapMax;

    ghidra.repositories.dir = cfg.repositoryDir;

    wrapper.app.parameter = mapToIndexedAttrs [
      authType
      (if (!cfg.authentication.useClientLogin) then "-u" else null)
      "-ip ${cfg.address}"
      "-i ${cfg.address}"
      "-p${toString cfg.port}"
      (if cfg.authentication.useAutoProvision then "-autoProvision" else null)
      (if cfg.authentication.allowAnonymous then "-anonymous" else null)
      cfg.repositoryDir
    ];

    wrapper.app.account = cfg.user;

    wrapper.console.title = cfg.console.title;
    wrapper.console.loglevel = cfg.console.loglevel;
    wrapper.console.format = cfg.console.format;

    wrapper.logfile = "";

    wrapper.lockfile = "/run/ghidra-server/ghidra-server.lck";
    wrapper.pidfile = "/run/ghidra-server/ghidra-server.pid";
  })

  ghidraServerConfigFile = (pkgs.formats.javaProperties { }).generate "ghidra-server.conf" ghidraServerConfig;
```
