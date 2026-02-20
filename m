From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Fri, 20 Feb 2026 23:10:46 +0000
Message-ID: <469580.c3937579108@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3937579108
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in Directory ~/.jameica/hibiscus/h2db use a script to convert the DB manually. This script is untested I had comment out various stuff unitl it worked, but this can be a guide for those reading;

```
#!/bin/bash

DB_PATH="./hibiscus"
OLD_JAR="h2-1.4.199.jar"
NEW_JAR="h2-2.3.232.jar"

# 1. DOWNLOAD JARS
[ ! -f "$OLD_JAR" ] && curl -L https://repo1.maven.org/maven2/com/h2database/h2/1.4.199/h2-1.4.199.jar -o $OLD_JAR
[ ! -f "$NEW_JAR" ] && curl -L https://repo1.maven.org/maven2/com/h2database/h2/2.3.232/h2-2.3.232.jar -o $NEW_JAR

COMBINED_PWD='xyz xyz' # Yes, really twice the PW. Look it up in Jameica => Hibiscus Menu => About => DB
echo ">>> Exporting from legacy PageStore (.h2.db)..."
java -cp $OLD_JAR org.h2.tools.Script \
     -url "jdbc:h2:$DB_PATH;CIPHER=XTEA;MV_STORE=FALSE;FILE_LOCK=NO" \
     -user hibiscus \
     -password "$COMBINED_PWD" \
     -script backup.sql

echo ">>> Creating new v2.3.232 database..."
java -cp $NEW_JAR org.h2.tools.RunScript \
         -url "jdbc:h2:$DB_PATH;CIPHER=AES;NON_KEYWORDS=USER,VALUE" \
         -user hibiscus \
         -password "$COMBINED_PWD" \
         -script backup.sql \
         -options FROM_1X

```
