From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Wed, 29 Jul 2026 19:49:02 +0000
Message-ID: <520015.rc3677606445@nixpkgs.nixlore.dev>
In-Reply-To: <520015.rc3246178389@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev> <520015.rc3246178389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#discussion_r3677606445
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photon-geocoder/package.nix b/pkgs/by-name/ph/photon-geocoder/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gradle,
> +  makeWrapper,
> +  jre,
> +  javaOpts ? "-Xms16g -Xmx16g",

This doesn't really work because the subsequent arguments are passed to the jar, and not to the java call.

The way it's currently structured the wrapper looks like this:
```
$ cat /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/bin/photon
#! /nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -e
exec "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java"  -Xms16g -Xmx16g -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/share/photon/photon-1.1.0.jar "$@"

$ "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java"  -Xms16g -Xmx16g -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/share/photon/photon-1.1.0.jar -h       
Photon is an open source geocoder built for OpenStreetMap data. It is based on
OpenSearch - an efficient, powerful and highly scalable search platform.

This command-line tool allows to import, export and update a Photon database and
to run the Photon API server.

Usage: photon [-h] [<command> <options>]

These are the commands available. For more information on each command and its
options, use 'photon <command> -h'.

Commands:

import             Create a Photon database from a Nominatim database or a Json
                   dump.
update             Update a Photon database from a Nominatim database.
update-init        Set up a Nominatim database for updating a Photon database.
dump-nominatim-db  Export contents of a Nominatim database to a Json dump file.
serve              Run a Photon geocoding webserver using an existing database.
```
Using the `import` command as a demo, normally:
```
$ "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java"  -Xms16g -Xmx16g -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/s
hare/photon/photon-1.1.0.jar import
2026-07-29 12:47:20,944 [main] INFO  de.komoot.photon.App - Start up database cluster, this might take some time.
Cluster Name: photon
Base Path:    /home/jasper/repos/photon-db-downloader/./photon_data
Num Of Node:  1
Node Name:      Node 1
HTTP Port:      9201
Data Directory: /home/jasper/repos/photon-db-downloader/./photon_data/node_1/data
Log Directory:  /home/jasper/repos/photon-db-downloader/./photon_data/node_1/logs
[2026-07-29T12:47:21,228][INFO ][o.o.n.Node               ] version[3.6.0], pid[37872], build[unknown/unknown/unknown], OS[Linux/7.0.5/amd64], JVM[Oracle Corporation/OpenJDK 64-Bit Server VM/21.0.10/21.0.10+7-nixos]
[2026-07-29T12:47:21,228][INFO ][o.o.n.Node               ] JVM home [/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/lib/openjdk]
[2026-07-29T12:47:21,232][INFO ][o.o.n.Node               ] JVM arguments [-Xms16g, -Xmx16g]
...
```
Putting the javaopts before the `import` command:
```
$ "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java" -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/share/photon/photo
n-1.1.0.jar -Xms16g -Xmx16g import
2026-07-29 12:48:00,826 [main] WARN  de.komoot.photon.cli.PhotonCli - Could not start photon: Expected a command, got -Xms16g
Photon is an open source geocoder built for OpenStreetMap data. It is based on
OpenSearch - an efficient, powerful and highly scalable search platform.

This command-line tool allows to import, export and update a Photon database and
to run the Photon API server.

Usage: photon [-h] [<command> <options>]

These are the commands available. For more information on each command and its
options, use 'photon <command> -h'.

Commands:

import             Create a Photon database from a Nominatim database or a Json
                   dump.
update             Update a Photon database from a Nominatim database.
update-init        Set up a Nominatim database for updating a Photon database.
dump-nominatim-db  Export contents of a Nominatim database to a Json dump file.
serve              Run a Photon geocoding webserver using an existing database.
```
Putting it after the import command:
```
 "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java" -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/share/photon/photon-1.1.0.jar import -Xms16g -Xmx16g
2026-07-29 12:48:28,471 [main] WARN  de.komoot.photon.cli.PhotonCli - Could not start photon: Was passed main parameter '-Xms16g' but no main parameter was defined in your arg class
Usage: photon import [options]
...
```
For this to be configurable at runtime would require some way of distinguishing arguments to be passed to java and ones to be passed to the jar.

One option is just an env var like this which works but feels a little non-standard:
```
$ export PHOTON_JAVA_OPTS="-Xms16g -Xmx16g"

$ "/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java" $PHOTON_JAVA_OPTS -jar /nix/store/6jgfwhqc01xcvc32rx190qjrwxklb5wb-photon-geocoder-1.1.0/
share/photon/photon-1.1.0.jar import
2026-07-29 12:53:00,886 [main] INFO  de.komoot.photon.App - Start up database cluster, this might take some time.
Cluster Name: photon
Base Path:    /home/jasper/repos/photon-db-downloader/./photon_data
Num Of Node:  1
Node Name:      Node 1
HTTP Port:      9201
Data Directory: /home/jasper/repos/photon-db-downloader/./photon_data/node_1/data
Log Directory:  /home/jasper/repos/photon-db-downloader/./photon_data/node_1/logs
[2026-07-29T12:53:01,189][INFO ][o.o.n.Node               ] version[3.6.0], pid[38120], build[unknown/unknown/unknown], OS[Linux/7.0.5/amd64], JVM[Oracle Corporation/OpenJDK 64-Bit Server VM/21.0.10/21.0.10+7-nixos]
[2026-07-29T12:53:01,189][INFO ][o.o.n.Node               ] JVM home [/nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/lib/openjdk]
[2026-07-29T12:53:01,193][INFO ][o.o.n.Node               ] JVM arguments [-Xms16g, -Xmx16g]
```
If this is acceptable I can update the derivation to include the java opts like this instead.
