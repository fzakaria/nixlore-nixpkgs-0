From: "TimRensen" <TimRensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus Mongodb Exporter - Collectors seemingly concated wrongly
Date: Wed, 15 Oct 2025 15:40:12 +0000
Message-ID: <452291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452291
X-GitHub-Login: TimRensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using the mondodb exporter i tried to add collectors to the config.
```
mongodb = {
  enable = true;
  listenAddress = "127.0.0.1";
  port = 9216;
  uri = "mongodb://127.0.0.1:27017/?authSource=admin";
  collector = [ "dbstats" ];  <----------------------------  This doesnt seem to work
  extraFlags = [  <----------------------------------------  This works
    "--collector.dbstats"
  ];
};
```
Error message when trying to use `collector = [ "dbstats" ];`
`mongodb_exporter: error: unknown flag --collect.dbstats, did you mean "--collector.dbstats"?`

It seems like that the ExecStart command is getting build wrongly. Instead of "collector" it only uses "collect":
``` 
ExecStart = ''
  ${getExe pkgs.prometheus-mongodb-exporter} \
    --mongodb.uri="${cfg.uri}" \
    ${
      if cfg.collectAll then
        "--collect-all"
      else
        concatMapStringsSep " " (x: "--collect.${x}") cfg.collector   <---------  Probably wrong concat, should be "--collector.${x}"
    } \
   ...
'';
```
found in [SourceCode](https://github.com/NixOS/nixpkgs/blob/cf3f5c4def3c7b5f1fc012b3d839575dbe552d43/nixos/modules/services/monitoring/prometheus/exporters/mongodb.nix#L92)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452291
