From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: some buttons not working because JavaFX version
Date: Sat, 10 Jan 2026 17:54:20 +0000
Message-ID: <475932.c3733288872@nixpkgs.nixlore.dev>
In-Reply-To: <475932@nixpkgs.nixlore.dev>
References: <475932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475932#issuecomment-3733288872
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make @msgilligan’s life easier (and to document this so @benalleng and others can reproduce it), here’s what I’ve done and how to make it work.

### 1) Update Sparrow to support JDK 25

nixpkgs-unstable currently only provides Zulu JDK 25, so Sparrow needs to be updated to a version that supports this JDK. This is what the current PR patch addresses.

If Sparrow is not updated, it fails at runtime with the following error:

```
java.lang.IllegalStateException: Can't find pane
```

### 2) New JPMS-related error after updating Sparrow
Once Sparrow is updated, the previous error disappears, but a new one shows up. This appears to be related to JPMS permissions rather than a NixOS-specific build issue, so it should likely be addressed upstream.

The error is:

```
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.IllegalAccessError: superclass access check failed: class org.jdbi.v3.core.statement.JdbiStatementEvent (in module com.sparrowwallet.merged.module) cannot access class jdk.jfr.Event (in module jdk.jfr) because module com.sparrowwallet.merged.module does not read module jdk.jfr [in thread "JavaFX Application Thread"]
```

#### Temporary workaround

To get things working right now, you can do the following:

1) Use a locally built Sparrow tarball

Change the src attribute of the package to point to your own Sparrow build:


For fixing it right now you can:

1) Change the `src` of the package to be your own build of sparrow (on pkgs/by-name/sp/sparrow/package.nix):

```
  src = ./sparrowwallet-2.3.2-x86_64.tar.gz;
```

2) Build Sparrow with the JFR patch

You'll need to build Sparrow with a JFR-related patch. You can clone my fork, which includes the fix: https://github.com/Pablito2020/sparrow/tree/fix-jfr

3) Build it with docker

Yes, this uses Docker, I didn't have time to fully "nixify" the build, and pure evaluation can be painful to debug in this case.

Here's the Dockerfile:

```Dockerfile
# base with JDK22
FROM eclipse-temurin:22-jdk

# Install required tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      zip tar git ca-certificates \
      rpm fakeroot \
    && rm -rf /var/lib/apt/lists/*

# Create user
RUN useradd -m builder
USER builder

# Create workable app dir and gradle cache
WORKDIR /home/builder/app
ENV GRADLE_USER_HOME=/home/builder/.gradle

# Copy project
COPY --chown=builder:builder . .

# Ensure wrapper executable
RUN chmod +x gradlew

# Build normal distribution
RUN ./gradlew clean jpackage \
    && ./gradlew packageTarDistribution

# Copy artifacts into dist
RUN mkdir -p /home/builder/dist \
    && cp build/jpackage/*.tar.gz /home/builder/dist/

# Build headless distribution (optional)
RUN ./gradlew -Djava.awt.headless=true clean jpackage \
    && ./gradlew -Djava.awt.headless=true packageTarDistribution \
    && cp build/jpackage/*-headless*.tar.gz /home/builder/dist/ || true

# Final step: list artifacts
CMD ["sh", "-c", "echo \"Build finished.\" && ls -l /home/builder/dist"]
```

Then run the following commands:
```
docker build -t my-java-build .
cid=$(docker create my-java-build)
mkdir -p dist
docker cp "$cid":/home/builder/dist/. ./dist/
```

Finally, copy dist/sparrowwallet-2.3.2-x86_64.tar.gz into your nixpkgs repo, and it should work.

Hope this helps 🙂
