From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: fails to launch on x86_64-linux
Date: Fri, 05 Sep 2025 16:43:08 +0000
Message-ID: <440379.c3259020782@nixpkgs.nixlore.dev>
In-Reply-To: <440379@nixpkgs.nixlore.dev>
References: <440379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440379#issuecomment-3259020782
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea, tried it and didn't work.
I tried both this
```nix
services.stirling-pdf.environment =
    {
    INSTALL_BOOK_AND_ADVANCED_HTML_OPS = "true";
    SERVER_PORT = 3000;
    };
```
and this
```nix
services.stirling-pdf.environment =
    {
    # INSTALL_BOOK_AND_ADVANCED_HTML_OPS = "true";
    SERVER_PORT = 3000;
    };
```

To prevent any weird closed port, I added this to my confing during the tests
```nix
networking.firewall.allowedTCPPorts = [ 3000 40024 ];  #simplex uses 40024
```
I got this in both scenarios:
```console
$ sudo systemctl status stirling-pdf.service 

× stirling-pdf.service
     Loaded: loaded (/etc/systemd/system/stirling-pdf.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2025-09-05 19:36:09 EEST; 2min 59s ago
   Duration: 38.804s
 Invocation: 895896937abf4cf39357aa5759e44b01
    Process: 916 ExecStart=/nix/store/rc4j5b589537q7rjsgzasza864ycd658-stirling-pdf-1.2.0/bin/Stirling-PDF (code=exited, status=1/FAILURE)
   Main PID: 916 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 200.2M read, 148K written
   Mem peak: 773.4M
        CPU: 1min 17.681s

Sep 05 19:36:08 nixos Stirling-PDF[916]:         at org.h2.jdbc.JdbcConnection.prepareStatement(JdbcConnection.java:687)
Sep 05 19:36:08 nixos Stirling-PDF[916]:         at com.zaxxer.hikari.pool.ProxyConnection.prepareStatement(ProxyConnection.java:342)
Sep 05 19:36:08 nixos Stirling-PDF[916]:         at com.zaxxer.hikari.pool.HikariProxyConnection.prepareStatement(HikariProxyConnection.java)
Sep 05 19:36:08 nixos Stirling-PDF[916]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl$4.doPrepare(StatementPreparerImpl.java:151)
Sep 05 19:36:08 nixos Stirling-PDF[916]:         at org.hibernate.engine.jdbc.internal.StatementPreparerImpl$StatementPreparationTemplate.prepareStatement(StatementPreparerImpl.java:180)
Sep 05 19:36:08 nixos Stirling-PDF[916]:         ... 76 common frames omitted
Sep 05 19:36:08 nixos Stirling-PDF[916]: 19:36:08.789 [Thread-10] INFO  s.s.c.config.TempFileShutdownHook - Shutdown cleanup complete. Deleted 0 temporary files/directories
Sep 05 19:36:09 nixos systemd[1]: stirling-pdf.service: Main process exited, code=exited, status=1/FAILURE
Sep 05 19:36:09 nixos systemd[1]: stirling-pdf.service: Failed with result 'exit-code'.
Sep 05 19:36:09 nixos systemd[1]: stirling-pdf.service: Consumed 1min 17.681s CPU time, 773.4M memory peak, 200.2M read from disk, 148K written to disk.
```

Also, this is what I did to check the 3000 and 8080 ports (tried it with sudo too). I got no output:
```console
$ ss -tunlp | grep 3000

```
```console
$ ss -tunlp | grep 8080

```
(`$ ss -tunlp` gives an output of all the currenlty used ports.)
