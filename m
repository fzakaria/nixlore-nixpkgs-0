From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: initialize 4.0.1 as spark_4_0 and update default vers.
Date: Wed, 10 Sep 2025 03:20:13 +0000
Message-ID: <441064.c3273083350@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064#issuecomment-3273083350
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIxOS test is failing: `[nix-shell:~/.cache/nixpkgs-review/pr-441064]$ nix build ./nixpkgs#spark.tests.sparkCluster -L --no-link`
```
...
vm-test-run-spark> master # [   36.390214] systemd[1]: spark-master.service: Scheduled restart job, restart counter is at 4.
vm-test-run-spark> master # [   36.394093] systemd[1]: Starting spark master service....
vm-test-run-spark> master # [   36.474461] start-master.sh[1290]: starting org.apache.spark.deploy.master.Master, logging to /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   43.699182] start-master.sh[1290]: failed to launch: nice -n 0 /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/spark-class org.apache.spark.deploy.master.Master --host 0.0.0.0 --port 7077 --webui-port 8080
vm-test-run-spark> master # [   43.704347] start-master.sh[1375]:   Error: LinkageError occurred while loading main class org.apache.spark.launcher.Main
vm-test-run-spark> master # [   43.705183] start-master.sh[1375]:       java.lang.UnsupportedClassVersionError: org/apache/spark/launcher/Main has been compiled by a more recent version of the Java Runtime (class file version 61.0), this version of the Java Runtime only recognizes class file versions up to 55.0
vm-test-run-spark> master # [   43.707092] start-master.sh[1375]:   /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/.spark-class-wrapped: line 97: CMD: bad array subscript
vm-test-run-spark> master # [   43.708175] start-master.sh[1290]: full log in /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   43.758189] stop-master.sh[1380]: no org.apache.spark.deploy.master.Master to stop
vm-test-run-spark> master # [   43.760180] systemd[1]: spark-master.service: Deactivated successfully.
vm-test-run-spark> master # [   43.761234] systemd[1]: Started spark master service..
vm-test-run-spark> master # [   43.905962] systemd[1]: spark-master.service: Scheduled restart job, restart counter is at 5.
vm-test-run-spark> master # [   43.915220] systemd[1]: Starting spark master service....
vm-test-run-spark> master # [   44.004471] start-master.sh[1392]: starting org.apache.spark.deploy.master.Master, logging to /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   51.241487] start-master.sh[1392]: failed to launch: nice -n 0 /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/spark-class org.apache.spark.deploy.master.Master --host 0.0.0.0 --port 7077 --webui-port 8080
vm-test-run-spark> master # [   51.247257] start-master.sh[1477]:   Error: LinkageError occurred while loading main class org.apache.spark.launcher.Main
vm-test-run-spark> master # [   51.248138] start-master.sh[1477]:       java.lang.UnsupportedClassVersionError: org/apache/spark/launcher/Main has been compiled by a more recent version of the Java Runtime (class file version 61.0), this version of the Java Runtime only recognizes class file versions up to 55.0
vm-test-run-spark> master # [   51.249783] start-master.sh[1477]:   /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/.spark-class-wrapped: line 97: CMD: bad array subscript
vm-test-run-spark> master # [   51.250995] start-master.sh[1392]: full log in /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   51.298765] stop-master.sh[1482]: no org.apache.spark.deploy.master.Master to stop
vm-test-run-spark> master # [   51.300418] systemd[1]: spark-master.service: Deactivated successfully.
vm-test-run-spark> master # [   51.301757] systemd[1]: Started spark master service..
vm-test-run-spark> master # [   51.406126] systemd[1]: spark-master.service: Scheduled restart job, restart counter is at 6.
vm-test-run-spark> master # [   51.413937] systemd[1]: Starting spark master service....
vm-test-run-spark> master # [   51.491414] start-master.sh[1494]: starting org.apache.spark.deploy.master.Master, logging to /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   58.697699] start-master.sh[1494]: failed to launch: nice -n 0 /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/spark-class org.apache.spark.deploy.master.Master --host 0.0.0.0 --port 7077 --webui-port 8080
vm-test-run-spark> master # [   58.707354] start-master.sh[1579]:   Error: LinkageError occurred while loading main class org.apache.spark.launcher.Main
vm-test-run-spark> master # [   58.708507] start-master.sh[1579]:       java.lang.UnsupportedClassVersionError: org/apache/spark/launcher/Main has been compiled by a more recent version of the Java Runtime (class file version 61.0), this version of the Java Runtime only recognizes class file versions up to 55.0
vm-test-run-spark> master # [   58.710616] start-master.sh[1579]:   /nix/store/da0y5j0zi9xrr9mhcg4sb17p8dmgs8vd-spark-4.0.1/bin/.spark-class-wrapped: line 97: CMD: bad array subscript
vm-test-run-spark> master # [   58.711556] start-master.sh[1494]: full log in /var/log/spark/spark-spark-org.apache.spark.deploy.master.Master-1-master.out
vm-test-run-spark> master # [   58.766384] stop-master.sh[1584]: no org.apache.spark.deploy.master.Master to stop
vm-test-run-spark> master # [   58.768882] systemd[1]: spark-master.service: Deactivated successfully.
vm-test-run-spark> master # [   58.769457] systemd[1]: Started spark master service..
...
```
