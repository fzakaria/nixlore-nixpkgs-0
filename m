From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trimmomatic: 0.39 -> 0.40
Date: Fri, 03 Oct 2025 17:01:48 +0000
Message-ID: <435542.rc2402667509@nixpkgs.nixlore.dev>
In-Reply-To: <435542.rc2401579705@nixpkgs.nixlore.dev>
References: <435542@nixpkgs.nixlore.dev> <435542.rc2401579705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435542#discussion_r2402667509
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
> @@ -1,70 +1,49 @@
> [...]
>  
> -    install -Dm644 dist/jar/trimmomatic-*.jar -t $out/share/trimmomatic
> +    install -Dm644 target/trimmomatic-${version}.jar -t $out/share/trimmomatic
>      cp -r adapters $out/share/trimmomatic
>  
> -    makeWrapper ${jre}/bin/java $out/bin/trimmomatic \
> -        --add-flags "-jar $out/share/trimmomatic/trimmomatic-*.jar"
> +    makeWrapper ${lib.getBin jre_minimal}/bin/java $out/bin/trimmomatic \

Yes, I tested it in single end (SE) mode, with logging and summary. I also used most of the clipping parameters. I don't know if this is really fully exhaustive, but everything seems to work fine. I think it's because they revamped the whole build system, so everything works much smoother than before. Here's what I did, for the record:
`> trimmomatic SE -trimlog trim.log -summary trimsum.txt  Test_adapter_contamination.fq.gz out.fq.gz ILLUMINACLIP:TruSeq3-SE.fa:2:30:10 LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:36`

trimsum.txt:
```
Surviving Reads: 31305
Surviving Read Percent: 99.48
Dropped Reads: 164
Dropped Read Percent: 0.52
```
[trim.log.gz](https://github.com/user-attachments/files/22684856/trim.log.gz)
