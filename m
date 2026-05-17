From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sun, 17 May 2026 09:01:02 +0000
Message-ID: <521022.rc3254337005@nixpkgs.nixlore.dev>
In-Reply-To: <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev> <521022.patch.ab474d84bcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#discussion_r3254337005
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -213,13 +130,16 @@ in
> [...]
> -              preparedSettings = removeAttrs cfg.settings (
> -                lib.optional (cfg.settings.ProcMonitorMethod != "ebpf") "Ebpf"
> -              );
> +              combinedSettingsFile = pkgs.runCommand "opensnitch-config.json" { } ''
> +                ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package}/etc/opensnitchd/default-config.json ${format.generate "config.json" cfg.settings} >"$out"
> +                if ${lib.getExe pkgs.jq} -e '.ProcMonitorMethod == "ebpf"'; then
> +                  ${lib.getExe pkgs.jq} 'del(.Ebpf)' "$out" >"$out"
> +                fi

Hmm, this line doesn't look quite right.
The old code intended to *remove* the `"Ebpf"` config block if `ProcMonitorMethod` was NOT ebpf.
The jq expression is missing an input file to act on (`"$out"`?), meaning this is a noop (jq will fail and never enter the if). Even if it had an input, the condition is inverted.
The intention of this is to NOT introduce a dependency on `config.boot.kernelPackages.opensnitch-ebpf` if ebpf is not selected as a backend.
`Ebpf.ModulesPath` is nulled out if the backend is not `ebpf`, so we can probably just drop this special case:
```suggestion
```
Currently this produces a json with null fields, which is entirely acceptable:
`"ProcMonitorMethod": "audit"`
```json
{
  "Server": {
    "Address": "unix:///tmp/osui.sock",
    "Authentication": {
      "Type": "simple",
      "TLSOptions": {
        "CACert": "",
        "ServerCert": "",
        "ClientCert": "",
        "ClientKey": "",
        "SkipVerify": false,
        "ClientAuthType": "no-client-cert"
      }
    },
    "LogFile": "/dev/stdout"
  },
  "DefaultAction": "deny",
  "DefaultDuration": "once",
  "InterceptUnknown": false,
  "ProcMonitorMethod": "audit",
  "LogLevel": 1,
  "LogUTC": true,
  "LogMicro": false,
  "Firewall": "nftables",
  "FwOptions": {
    "ConfigPath": "/etc/opensnitchd/system-fw.json",
    "MonitorInterval": "15s",
    "QueueBypass": true
  },
  "Rules": {
    "Path": "/var/lib/opensnitch/rules",
    "EnableChecksums": false
  },
  "Ebpf": {
    "EventsWorkers": 8,
    "QueueEventsSize": 0,
    "ModulesPath": null
  },
  "Stats": {
    "MaxEvents": 250,
    "MaxStats": 25,
    "Workers": 6
  },
  "Internal": {
    "GCPercent": 100,
    "FlushConnsOnStart": true
  },
  "Audit": {
    "AudispSocketPath": "/run/audit/audispd_events"
  }
}
```
Notice `"ModulesPath": null`
