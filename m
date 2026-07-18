From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gol: fix fetchedMavenDeps hash
Date: Sat, 18 Jul 2026 20:17:07 +0000
Message-ID: <475461.c5012771807@nixpkgs.nixlore.dev>
In-Reply-To: <475461@nixpkgs.nixlore.dev>
References: <475461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475461#issuecomment-5012771807
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta
I think the problem is an update of maven witch changes the core plugins of maven.

https://ryantm.github.io/nixpkgs/languages-frameworks/maven/#stable-maven-plugins

What i did.
1. clone code for gol-tool
2. change pom.xml to include
```
        <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-enforcer-plugin</artifactId>
        <version>3.3.0</version>
        <executions>
            <execution>
            <id>enforce-plugin-versions</id>
            <goals>
                <goal>enforce</goal>
            </goals>
            <configuration>
                <rules>
                <requirePluginVersions />
                </rules>
            </configuration>
            </execution>
        </executions>
        </plugin>
```
3. `mvn install`
4. See error:
https://github.com/user-attachments/assets/5fe06329-ae2d-44dd-ba4a-74e961df6556
5. add missing plugins to pom.xml with current version
```
        <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-enforcer-plugin</artifactId>
        <version>3.3.0</version>
        <executions>
            <execution>
            <id>enforce-plugin-versions</id>
            <goals>
                <goal>enforce</goal>
            </goals>
            <configuration>
                <rules>
                <requirePluginVersions />
                </rules>
            </configuration>
            </execution>
        </executions>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-surefire-plugin</artifactId>
            <version>3.5.6</version>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-jar-plugin</artifactId>
            <version>3.5.0</version>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-clean-plugin</artifactId>
            <version>3.5.0</version>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-install-plugin</artifactId>
            <version>3.1.4</version>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-resources-plugin</artifactId>
            <version>3.5.0</version>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-deploy-plugin</artifactId>
            <version>3.1.4</version>
        </plugin>
```
7. create patch file `git diff > patch-file.patch`
8. move patch-file.patch in the gol package folder
9. add the patch to package.nix
```
  # patch file to fix maven not explicit dependency version
  patches = [
    ./patch-file.patch
  ];
```
11. change mvnHash to force mvn redownload
12. save new hash as new mvnHash `mvnHash = "sha256-oI8WCrmBaq+Ovq1iwTGbj6RYvzuIHj7Hvp+UmyGTx4s=";`
13. If you used the same versions for the mvn plugins as i the hash should be the same.
