From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:46:57 +0000
Message-ID: <465533.c3590127395@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#issuecomment-3590127395
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the nitpicks and improvements neo4j fails to start for me:
```
/nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/bin/neo4j start --verbose
Directories in use:
home:         /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j
config:       /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/conf
logs:         /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/logs
plugins:      /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/plugins
import:       /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/import
data:         /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/data
certificates: /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/certificates
licenses:     /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/licenses
run:          /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/run
Starting Neo4j.
Unable to start. See user log for details.
org.neo4j.server.startup.BootFailureException: Failure to create the user log file /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/logs/neo4j.log due to /nix/store/9jr9r81jh62nnjmgqwb61kdsxh3gnch0-neo4j_4-4.4.46/share/neo4j/logs/neo4j.log: Read-only file system
        at org.neo4j.server.startup.ProcessManager.run(ProcessManager.java:143)
        at org.neo4j.server.startup.AbstractUnixBootloaderOs.start(AbstractUnixBootloaderOs.java:34)
        at org.neo4j.server.startup.UnixBootloaderOs.start(UnixBootloaderOs.java:50)
        at org.neo4j.server.startup.Bootloader.start(Bootloader.java:81)
        at org.neo4j.server.startup.Neo4jCommand$Start.call(Neo4jCommand.java:66)
        at org.neo4j.server.startup.Neo4jCommand$Start.call(Neo4jCommand.java:60)
        at picocli.CommandLine.executeUserObject(CommandLine.java:1953)
        at picocli.CommandLine.access$1300(CommandLine.java:145)
        at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2352)
        at picocli.CommandLine$RunLast.handle(CommandLine.java:2346)
        at picocli.CommandLine$RunLast.handle(CommandLine.java:2311)
        at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2179)
        at picocli.CommandLine.execute(CommandLine.java:2078)
        at org.neo4j.server.startup.Neo4jCommand.main(Neo4jCommand.java:166)
        at org.neo4j.server.startup.Neo4jBoot.main(Neo4jBoot.java:31)
```
