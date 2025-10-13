From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: bloodhound-ce
Date: Mon, 13 Oct 2025 07:42:44 +0000
Message-ID: <427939.c3396255176@nixpkgs.nixlore.dev>
In-Reply-To: <427939@nixpkgs.nixlore.dev>
References: <427939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427939#issuecomment-3396255176
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/1ea8b214-e415-4263-943f-281f36966d67

I finally got it running.

I also added a NixOS service module so i can enable and setup BloodHound-CE via `services.bloodhound-ce`:
```nix
  # BloodHound-CE service settings
  services.bloodhound-ce = {
    enable = true;
    package = pkgs.bloodhound-ce;
    openFirewall = true;
    # optional DB env if not using ident socket auth
    # database.passwordFile = "/run/secrets/bh-db.env"; # contains: PGPASSWORD=...
    settings = {
      server.host = "127.0.0.1";
      server.port = 9090;
    };

    database = {
      host = "127.0.0.1";
      user = "bloodhound";
      name = "bloodhound";
      password = "bloodhound";
      # passwordFile = "/run/secrets/bh-db.env"; # bhe_database_secret=...
    };

    # We need to use the Neo4j LTS version 4.4.x because In Neo4j 5.x the legacy procedure CALL db.indexes() was removed (replaced by SHOW INDEXES). BloodHound CE 8 still calls db.indexes, so it expects Neo4j 4.4.x.
    # See: https://github.com/SpecterOps/BloodHound/blob/03454913830fec12eebc4451dca8af8b3b3c44d7/tools/docker-compose/neo4j.Dockerfile#L17
    neo4j = {
      host = "127.0.0.1";
      port = 7687;
      database = "neo4j";
      user = "neo4j";
      password = "Password1337";
      # passwordFile = "/run/secrets/bh-neo4j.env"; # bhe_neo4j_secret=...
    };
  };
```
```bash
❯ systemctl status bloodhound-ce
● bloodhound-ce.service - BloodHound Community Edition API
     Loaded: loaded (/etc/systemd/system/bloodhound-ce.service; enabled; preset: ignored)
     Active: active (running) since Mon 2025-10-13 09:15:39 CEST; 27min ago
 Invocation: 338b2f09dbf943f19a99416e8a1c49a1
   Main PID: 193950 (bloodhound-real)
         IP: 416.1K in, 14.7M out
         IO: 0B read, 0B written
      Tasks: 21 (limit: 39321)
     Memory: 22.2M (peak: 32.4M)
        CPU: 1.376s
     CGroup: /system.slice/bloodhound-ce.service
             └─193950 /nix/store/kf95d5f03049yr15yda4n2avwrdly65z-bloodhound-ce-8.2.0/bin/bloodhound -configfile /etc/bloodhound/bloodhound.config.json

Oct 13 09:35:35 redflake-stellaris16 bloodhound[193950]: {"time":"2025-10-13T09:35:35.853646838+02:00","level":"INFO","message":"GET /ui/assets/Login-ClvGL3pN.js","proto":"HTTP/1.1","referer":"http://127.0.0.1:9090/ui/login","user_agent":">
Oct 13 09:35:35 redflake-stellaris16 bloodhound[193950]: {"time":"2025-10-13T09:35:35.854583059+02:00","level":"INFO","message":"GET /ui/assets/LoginPage-DAV7Ub2Z.js","proto":"HTTP/1.1","referer":"http://127.0.0.1:9090/ui/login","user_agen>
Oct 13 09:35:35 redflake-stellaris16 bloodhound[193950]: {"time":"2025-10-13T09:35:35.85662836+02:00","level":"INFO","message":"GET /ui/assets/OneTimePasscodeForm-BgKAMJSx.js","proto":"HTTP/1.1","referer":"http://127.0.0.1:9090/ui/login",">
```
